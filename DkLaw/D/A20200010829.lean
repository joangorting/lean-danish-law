import DkLaw.Basic

namespace DkLaw.D.A20200010829
open DkLaw

def law : Law :=
  ⟨"A20200010829", "/eli/lta/2020/108", "LBKH",
   "Bekendtgørelse af lov om kompensation til handicappede i erhverv m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "14 a" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "15 a" ⟨"active", 1, []⟩ .leaf))) "15 b" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "15 c" ⟨"active", 3, []⟩ .leaf) "15 d" ⟨"active", 1, []⟩ .leaf) "15 e" ⟨"active", 2, []⟩ (.node .leaf "15 f" ⟨"active", 3, []⟩ .leaf)) "15 g" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15 h" ⟨"active", 4, []⟩ .leaf) "15 i" ⟨"active", 6, []⟩ .leaf) "15 j" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf)))) "16 a" ⟨"active", 4, []⟩ (.node (.node (.node (.node (.node .leaf "16 b" ⟨"active", 2, []⟩ .leaf) "16 c" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "17 a" ⟨"active", 4, []⟩ .leaf)) "17 b" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17 c" ⟨"active", 1, []⟩ .leaf) "17 d" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "4 a" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"repealed", 0, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 3", "5", 2⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 14", "15 d", 0⟩, ⟨"§ 14 a, stk. 2", "7", 1⟩, ⟨"§ 15 b, stk. 1", "15", 0⟩, ⟨"§ 15 b, stk. 6", "15 b", 4⟩, ⟨"§ 15 c, stk. 1", "15", 0⟩, ⟨"§ 15 d", "15", 0⟩, ⟨"§ 15 f, stk. 1", "2", 0⟩, ⟨"§ 15 g", "2", 0⟩, ⟨"§ 15 h, stk. 1", "15 f", 0⟩, ⟨"§ 15 h, stk. 1", "15 g", 0⟩, ⟨"§ 15 i, stk. 1", "2", 0⟩, ⟨"§ 15 j, stk. 1", "2", 0⟩, ⟨"§ 15 j, stk. 2", "15 j", 1⟩, ⟨"§ 16 a, stk. 3", "15", 0⟩, ⟨"§ 16 a, stk. 3", "15 d", 0⟩, ⟨"§ 16 a, stk. 3", "16 a", 2⟩, ⟨"§ 16 c", "15", 0⟩, ⟨"§ 17 a, stk. 2", "15 b", 0⟩, ⟨"§ 17 a, stk. 3", "3", 2⟩, ⟨"§ 17 d, stk. 1", "17 d", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200010829
