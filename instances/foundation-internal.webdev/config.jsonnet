local permissionsTemplates = import '../../templates/permissions.libsonnet';

{
  project+: {
    fullName: "foundation-internal.webdev",
    displayName: "Eclipse Foundation WebDev",
    resourcePacks: 10,
  },
  deployment+: {
    host: "foundation.eclipse.org",
    prefix: "/ci/"+ $.project.shortName,
  },
  jenkins+: {
    staticAgentCount: 8, // fake higher number of staticAgent to increase controller's resources
    permissions+:
      // https://gitlab.eclipse.org/eclipsefdn/infrazilla/-/issues/1571#note_1985722
      permissionsTemplates.user("martin.lowe@eclipse-foundation.org", ["Credentials/Create", "Credentials/Update"]) +
      // https://github.com/eclipsefdn-ai-registry/ai-registry-core/issues/41#issuecomment-4799184356
      permissionsTemplates.user("jhelming@eclipsesource.com", ["Overall/Read"]) +
      // https://gitlab.eclipse.org/eclipsefdn/helpdesk/-/work_items/7692
      permissionsTemplates.user("ai-registry-trigger-bot@eclipse.org", ["Overall/Read", "Agent/Build"]) +
      // https://gitlab.eclipse.org/eclipsefdn/infrazilla/-/work_items/3319
      permissionsTemplates.user("sgraband@eclipsesource.com", ["Overall/Read"]) +
      permissionsTemplates.user("fmiftari@eclipsesource.com", ["Overall/Read"])
    ,
    plugins+: [
      "disable-failed-job",
      "docker-workflow",
      "gradle",
      "hashicorp-vault-plugin",
      "kubernetes-cli",
      "mail-watcher-plugin",
      "openshift-client",
      "pipeline-github",
      "pipeline-graph-view",
      "slack",
    ],
  },
  kubernetes+: {
    master+: {
      namespace: "foundation-internal-webdev"
    }
  },
  secrets+: {
    "gerrit-trigger-plugin": {},
  },
  storage: {
    storageClassName: "cephfs-new-retain",
  },
  seLinuxLevel: "s0:c28,c2",
}
