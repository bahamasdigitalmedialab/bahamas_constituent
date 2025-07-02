import 'dart:developer';

import 'package:flutter/material.dart';

import '../../../data/services/repository/mpteam_repo.dart';
import '../../../utils/utils.dart';
import '../model/mp_team_list_model.dart';

class MpTeamProvider extends ChangeNotifier {
  final MpTeamRepo mpTeamRepo = MpTeamRepo();
  final filterKeyController = TextEditingController();

  bool isLoading = false;
  setLoading(bool value){
    isLoading = value;
    notifyListeners();

  }
  List<TeamMember> teamList = [
    TeamMember(
        isActivated: true,
        title: "John Doe",
        role: "Forum Manager",
        mail: "Estherhoward@gmail.com"),
    TeamMember(
        isActivated: true,
        title: "John Doe",
        role: "Forum Manager",
        mail: "Estherhoward@gmail.com"),
    TeamMember(
        isActivated: false,
        title: "John Doe",
        role: "Forum Manager",
        mail: "Estherhoward@gmail.com"),
    TeamMember(
        isActivated: true,
        title: "John Doe",
        role: "Forum Manager",
        mail: "Estherhoward@gmail.com"),
  ];
  MpTeamData? _mpTeamList;
  MpTeamData? get mpTeamList => _mpTeamList;
  final List<MpTeam> _filteredByRole = [];
  List<MpTeam> get filteredByRole => _filteredByRole;
  final List<MpTeam> _teamMemberList = [];
  List<MpTeam> get teamMemberList => _teamMemberList;
  MpTeamData? _filteredMpTeamList;
  MpTeamData? get filteredMpTeamList => _filteredMpTeamList;



  void filterMembers(String query) {
    if (_mpTeamList == null) return;
    log("$_mpTeamList");
    if (query.isEmpty) {
      _filteredMpTeamList = _mpTeamList; // Reset to full list
    } else {
      final allMembers = _mpTeamList!.docs;
      final filteredList = allMembers
          .where((member) =>
      member.roles.toList().where((element) => element.toLowerCase().contains(query.toLowerCase()),).toList().isNotEmpty||
      member.name.toLowerCase().contains(query.toLowerCase()) ||member.roles.toList().contains(query.toLowerCase()) ||
          member.email.toLowerCase().contains(query.toLowerCase()) ||member.email.toLowerCase().contains(query.toLowerCase())
      )
          .toList();

      _filteredMpTeamList = MpTeamData(
          docs: filteredList,
          totalDocs: filteredList.length,
          limit: _mpTeamList!.limit,
          page: _mpTeamList!.page,
          totalPages: _mpTeamList!.totalPages,
          pagingCounter: _mpTeamList!.pagingCounter,
          hasPrevPage: _mpTeamList!.hasPrevPage,
          hasNextPage: _mpTeamList!.hasNextPage,
        );

    }

    notifyListeners();
  }

  Future<void> fetchMpTeam() async {
    if (isLoading) return;

setLoading(true);

    final result = await mpTeamRepo.fetchMpTeam();

    log("this is mp team list Data ==> ${result?.statusText}");

    if (result != null && result.statusText == "SUCCESS") {
      _mpTeamList = MpTeamData.fromJson(result.body['data']);
      // _filteredMpTeamList = MpTeamData.fromJson(result.body['data']);
      _filteredMpTeamList = _mpTeamList;
      notifyListeners();
setLoading(false);
    }
    else {
      Utils.toastMessage("Failed to load MP team");
      setLoading(false);

    }
    notifyListeners();
  }
}

class TeamMember {
  final String title;
  final String role;
  final String mail;
  final bool isActivated;

  TeamMember({
    required this.title,
    required this.role,
    required this.mail,
    required this.isActivated,
  });



}
