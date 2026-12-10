import DkLaw.Basic

namespace DkLaw.D.B20180064905
open DkLaw

def law : Law :=
  ⟨"B20180064905", "/eli/lta/2018/649", "BEKH",
   "Bekendtgørelse om føring af elkabler og vandrør", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "5", 1⟩, ⟨"§ 3, stk. 2", "13", 0⟩, ⟨"§ 3, stk. 2", "14", 0⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "12", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 1", "3", 3⟩, ⟨"§ 5, stk. 1", "12", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 5", "12", 0⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 4", "12", 0⟩, ⟨"§ 6, stk. 4", "4", 2⟩, ⟨"§ 6, stk. 5", "12", 0⟩, ⟨"§ 6, stk. 5", "5", 1⟩, ⟨"§ 6, stk. 5", "5", 2⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 2", "10", 1⟩, ⟨"§ 8, stk. 2", "13", 0⟩, ⟨"§ 8, stk. 2", "14", 0⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 9, stk. 2", "12", 0⟩, ⟨"§ 9, stk. 2", "8", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "1", 2⟩, ⟨"§ 10, stk. 1", "8", 3⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 5", "12", 0⟩, ⟨"§ 11, stk. 1", "1", 2⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 3", "8", 0⟩, ⟨"§ 11, stk. 4", "12", 0⟩, ⟨"§ 11, stk. 4", "9", 2⟩, ⟨"§ 11, stk. 5", "12", 0⟩, ⟨"§ 11, stk. 5", "10", 1⟩, ⟨"§ 11, stk. 5", "10", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 1", "5", 1⟩, ⟨"§ 14, stk. 1", "10", 1⟩, ⟨"§ 14, stk. 3", "5", 1⟩, ⟨"§ 14, stk. 3", "10", 1⟩, ⟨"§ 15", "2", 1⟩, ⟨"§ 15", "7", 1⟩, ⟨"§ 15", "3", 0⟩, ⟨"§ 15", "5", 1⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 15", "10", 1⟩, ⟨"§ 15", "4", 0⟩, ⟨"§ 15", "9", 0⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 15", "5", 2⟩, ⟨"§ 15", "10", 2⟩, ⟨"§ 15", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180064905
