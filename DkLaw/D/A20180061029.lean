import DkLaw.Basic

namespace DkLaw.D.A20180061029
open DkLaw

def law : Law :=
  ⟨"A20180061029", "/eli/lta/2018/610", "LBKH",
   "Bekendtgørelse af lov om Danmarks Statistik", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "12 a" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "2 a" ⟨"active", 5, []⟩ .leaf)) "2 b" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "3 a" ⟨"active", 3, []⟩ .leaf))) "3 b" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "3 c" ⟨"active", 2, []⟩ .leaf) "3 d" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "4 a" ⟨"active", 4, []⟩ (.node (.node .leaf "4 b" ⟨"active", 4, []⟩ .leaf) "4 c" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node (.node .leaf "9" ⟨"active", 2, []⟩ .leaf) "9 a" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2 b, stk. 2", "3 a", 0⟩, ⟨"§ 2 b, stk. 2", "8", 0⟩, ⟨"§ 2 b, stk. 2", "12", 0⟩, ⟨"§ 3 b, stk. 1", "3 a", 0⟩, ⟨"§ 3 b, stk. 1", "8", 0⟩, ⟨"§ 3 b, stk. 1", "12", 0⟩, ⟨"§ 3 c, stk. 1", "3 b", 0⟩, ⟨"§ 4 a, stk. 1", "4 c", 0⟩, ⟨"§ 4 a, stk. 2", "4 b", 2⟩, ⟨"§ 4 b, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 13, stk. 1", "3 a", 0⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "12 a", 0⟩, ⟨"§ 13, stk. 3", "9", 0⟩, ⟨"§ 15, stk. 2", "3 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180061029
