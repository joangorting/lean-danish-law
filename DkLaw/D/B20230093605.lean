import DkLaw.Basic

namespace DkLaw.D.B20230093605
open DkLaw

def law : Law :=
  ⟨"B20230093605", "/eli/lta/2023/936", "BEKH",
   "Bekendtgørelse for Færøerne om behandlingen af sager om modregning af erstatningsbeløb over for indsatte i Færøerne Arrest (modregningsbekendtgørelsen)", "Modregningsbekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230093605
