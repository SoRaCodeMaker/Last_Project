import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_project/entities/group.dart';
import 'package:flutter_project/repositories/app_repository.dart';
import 'package:uuid/uuid.dart';

import 'groups_event.dart';
import 'groups_state.dart';

class GroupsBloc extends Bloc<GroupsEvent, GroupsState> {
  final AppRepository _repository;
  final _uuid = const Uuid();

  GroupsBloc(this._repository) : super(GroupsLoading()) {
    on<LoadGroupsEvent>((event, emit) async {
      emit(GroupsLoading());
      try {
        final groups = await _repository.loadGroups();
        emit(GroupsLoaded(groups));
      } catch (e) {
        emit(GroupsError('Не удалось загрузить группы: $e'));
      }
    });

    on<CreateGroupEvent>((event, emit) async {
      final currentState = state;
      if (currentState is GroupsLoaded) {
        final newGroup = Group(id: _uuid.v4(), name: event.name);
        final updatedGroups = List<Group>.from(currentState.groups)
          ..add(newGroup);

        await _repository.saveGroups(updatedGroups);
        emit(GroupsLoaded(updatedGroups));
      }
    });

    on<DeleteGroupEvent>((event, emit) async {
      final currentState = state;
      if (currentState is GroupsLoaded) {
        final updatedGroups = currentState.groups
            .where((g) => g.id != event.groupId)
            .toList();

        await _repository.saveGroups(updatedGroups);
        emit(GroupsLoaded(updatedGroups));
      }
    });

    on<RenameGroupEvent>((event, emit) async {
      final currentState = state;
      if (currentState is GroupsLoaded) {
        final updatedGroups = currentState.groups.map((g) {
          if (g.id == event.groupId) {
            return g.copyWith(name: event.newName);
          }
          return g;
        }).toList();

        await _repository.saveGroups(updatedGroups);
        emit(GroupsLoaded(updatedGroups));
      }
    });

    on<UpdateGroupEvent>((event, emit) async {
      final currentState = state;
      if (currentState is GroupsLoaded) {
        final updatedGroups = currentState.groups.map((g) {
          if (g.id == event.updatedGroup.id) {
            return event.updatedGroup;
          }
          return g;
        }).toList();

        await _repository.saveGroups(updatedGroups);
        emit(GroupsLoaded(updatedGroups));
      }
    });
  }
}
