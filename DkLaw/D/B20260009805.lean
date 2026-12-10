import DkLaw.Basic

namespace DkLaw.D.B20260009805
open DkLaw

def law : Law :=
  ⟨"B20260009805", "/eli/lta/2026/98", "BEKH",
   "Bekendtgørelse om fritagelse for at møde til Forsvarets Dag på grund af COVID-19-pandemien", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260009805
