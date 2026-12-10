import DkLaw.Basic

namespace DkLaw.D.B20220101705
open DkLaw

def law : Law :=
  ⟨"B20220101705", "/eli/lta/2022/1017", "BEKH",
   "Bekendtgørelse om anbringelse af dømte i institution m.v. uden for fængsel eller arresthus (§ 78-bekendtgørelsen)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "5", 1⟩, ⟨"§ 1, stk. 3", "5", 2⟩, ⟨"§ 1, stk. 3", "3", 2⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "10", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "6", 0⟩, ⟨"§ 9, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 4", "12", 1⟩, ⟨"§ 11, stk. 4", "12", 2⟩, ⟨"§ 12, stk. 1", "10", 1⟩, ⟨"§ 13, stk. 2", "78", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13, stk. 2", "§ 78", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220101705
