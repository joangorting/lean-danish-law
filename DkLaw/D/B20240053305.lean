import DkLaw.Basic

namespace DkLaw.D.B20240053305
open DkLaw

def law : Law :=
  ⟨"B20240053305", "/eli/lta/2024/533", "BEKH",
   "Bekendtgørelse om hvilken kommune udgiften til folkeskolens undervisning m.v. endeligt påhviler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 3", "3", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 2", "7", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "2", 0⟩, ⟨"§ 10, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240053305
