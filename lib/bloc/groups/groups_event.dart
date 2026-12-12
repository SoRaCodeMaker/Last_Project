import 'package:equatable/equatable.dart';
import 'package:flutter_project/entities/group.dart';

abstract class GroupsEvent extends Equatable {
  const GroupsEvent();

  @override
  List<Object?> get props => [];
}

class LoadGroupsEvent extends GroupsEvent {}

class CreateGroupEvent extends GroupsEvent {
  final String name;
  const CreateGroupEvent(this.name);

  @override
  List<Object?> get props => [name];
}

class DeleteGroupEvent extends GroupsEvent {
  final String groupId;
  const DeleteGroupEvent(this.groupId);

  @override
  List<Object?> get props => [groupId];
}

class RenameGroupEvent extends GroupsEvent {
  final String groupId;
  final String newName;
  const RenameGroupEvent(this.groupId, this.newName);

  @override
  List<Object?> get props => [groupId, newName];
}

class UpdateGroupEvent extends GroupsEvent {
  final Group updatedGroup;
  const UpdateGroupEvent(this.updatedGroup);

  @override
  List<Object?> get props => [updatedGroup];
}
