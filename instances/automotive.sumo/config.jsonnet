local permissionsTemplates = import '../../templates/permissions.libsonnet';

{
  project+: {
    fullName: "automotive.sumo",
    displayName: "Eclipse SUMO",
    resourcePacks: 2,
  },
  jenkins+: {
    plugins+: [
      "embeddable-build-status",
    ],
    permissions+:
      permissionsTemplates.user("anonymous", ["Job/ViewStatus"])
  },
  storage: {
    storageClassName: "cephfs-new-retain",
  },
  seLinuxLevel: "s0:c54,c39",
}
