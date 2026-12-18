{
  project+: {
    fullName: "modeling.papyrus",
    displayName: "Eclipse Papyrus",
    resourcePacks: 3, //https://bugs.eclipse.org/bugs/show_bug.cgi?id=570916
  },
  jenkins+: {
    plugins+: [
      "dashboard-view",
      "nodejs",
      "oidc-provider", // https://gitlab.eclipse.org/eclipsefdn/helpdesk/-/work_items/8199
      "zentimestamp",
    ],
  },
  clouds+: {
    kubernetes+: {
      local currentCloud = self,
      templates+: {
        "ubuntu-2404-agent-6gb": currentCloud.templates["ubuntu-2404"] {
          labels: ["ubuntu-2404-agent-6gb", "centos-7-6gb"],
          kubernetes+: {
            resources+: {
              memory: {
                limit: "6144Mi",
                request: "6144Mi",
              },
            },
          },
        },
      },
    },
  },
  storage: {
    storageClassName: "cephfs-new-retain",
  },
  seLinuxLevel: "s0:c51,c10",
}