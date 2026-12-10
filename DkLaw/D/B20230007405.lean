import DkLaw.Basic

namespace DkLaw.D.B20230007405
open DkLaw

def law : Law :=
  ⟨"B20230007405", "/eli/lta/2023/74", "BEKH",
   "Bekendtgørelse om ansøgninger m.v. til visse ordninger for landbrugere i Tast selv i 2023", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 2", "6", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 2", "4", 1⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 2", "4", 0⟩, ⟨"§ 13, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230007405
