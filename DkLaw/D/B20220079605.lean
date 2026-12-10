import DkLaw.Basic

namespace DkLaw.D.B20220079605
open DkLaw

def law : Law :=
  ⟨"B20220079605", "/eli/lta/2022/796", "BEKH",
   "Bekendtgørelse om indberetning af statsstøtte i medarbejderaktieordningen for nye, mindre virksomheder", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 5", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220079605
