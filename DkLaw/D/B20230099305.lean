import DkLaw.Basic

namespace DkLaw.D.B20230099305
open DkLaw

def law : Law :=
  ⟨"B20230099305", "/eli/lta/2023/993", "BEKH",
   "Bekendtgørelse om Medicinpriser og leveringsforhold m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 2", "4", 4⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 4", "9", 0⟩, ⟨"§ 9", "7", 1⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 13", "6", 0⟩, ⟨"§ 13", "11", 1⟩, ⟨"§ 13", "2", 0⟩, ⟨"§ 13", "4", 1⟩, ⟨"§ 14, stk. 1", "10", 1⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 16", "6", 0⟩, ⟨"§ 16", "10", 0⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 17, stk. 1", "2", 0⟩, ⟨"§ 17, stk. 1", "3", 1⟩, ⟨"§ 17, stk. 1", "10", 1⟩, ⟨"§ 17, stk. 1", "10", 2⟩, ⟨"§ 17, stk. 1", "11", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230099305
