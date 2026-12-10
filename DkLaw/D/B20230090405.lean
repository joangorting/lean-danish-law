import DkLaw.Basic

namespace DkLaw.D.B20230090405
open DkLaw

def law : Law :=
  ⟨"B20230090405", "/eli/lta/2023/904", "BEKH",
   "Bekendtgørelse for Færøerne om anbringelse af dømte i institution m.v. uden for fængsel eller arresthus (§ 78-bekendtgørelsen)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "6", 1⟩, ⟨"§ 2, stk. 2", "6", 2⟩, ⟨"§ 2, stk. 2", "4", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 3", "7", 0⟩, ⟨"§ 10, stk. 3", "11", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 4", "13", 1⟩, ⟨"§ 12, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230090405
