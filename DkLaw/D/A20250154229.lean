import DkLaw.Basic

namespace DkLaw.D.A20250154229
open DkLaw

def law : Law :=
  ⟨"A20250154229", "/eli/lta/2025/1542", "LBKH",
   "Bekendtgørelse af lov om et skibsfinansieringsinstitut", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "1 a" ⟨"active", 4, []⟩ .leaf) "1 b" ⟨"active", 1, []⟩ (.node .leaf "10" ⟨"active", 1, []⟩ .leaf)) "11" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"repealed", 0, []⟩ .leaf))) "2 a" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2 b" ⟨"active", 1, []⟩ .leaf) "2 c" ⟨"active", 2, []⟩ .leaf) "2 d" ⟨"active", 4, []⟩ (.node .leaf "2 e" ⟨"active", 4, []⟩ .leaf)) "2 f" ⟨"active", 2, []⟩ (.node (.node .leaf "2 g" ⟨"active", 2, []⟩ .leaf) "2 h" ⟨"active", 4, []⟩ (.node .leaf "2 i" ⟨"active", 5, []⟩ .leaf)))) "2 j" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "3 a" ⟨"active", 3, []⟩ .leaf) "3 b" ⟨"active", 2, []⟩ (.node .leaf "3 c" ⟨"active", 8, []⟩ .leaf)) "3 d" ⟨"active", 2, []⟩ (.node (.node .leaf "3 e" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "4 a" ⟨"active", 2, []⟩ .leaf))) "5" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "5 a" ⟨"active", 2, []⟩ .leaf) "5 b" ⟨"active", 1, []⟩ .leaf) "5 c" ⟨"active", 2, []⟩ (.node .leaf "5 d" ⟨"repealed", 0, []⟩ .leaf)) "6" ⟨"repealed", 0, []⟩ (.node (.node .leaf "7" ⟨"repealed", 0, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2 c, stk. 2", "2 d", 0⟩, ⟨"§ 2 c, stk. 2", "2", 0⟩, ⟨"§ 2 c, stk. 2", "5", 0⟩, ⟨"§ 2 c, stk. 2", "2 c", 1⟩, ⟨"§ 2 e, stk. 4", "3 c", 5⟩, ⟨"§ 2 h, stk. 4", "2 i", 1⟩, ⟨"§ 2 i, stk. 1", "2 d", 2⟩, ⟨"§ 2 i, stk. 2", "2 i", 1⟩, ⟨"§ 2 i, stk. 3", "2 i", 1⟩, ⟨"§ 2 j, stk. 1", "2 i", 1⟩, ⟨"§ 2 j, stk. 2", "2 j", 1⟩, ⟨"§ 2 j, stk. 3", "2 j", 1⟩, ⟨"§ 3 a, stk. 1", "2 j", 1⟩, ⟨"§ 3 a, stk. 3", "2 h", 4⟩, ⟨"§ 3 a, stk. 3", "3 c", 5⟩, ⟨"§ 3 a, stk. 3", "3 c", 6⟩, ⟨"§ 3 a, stk. 3", "3 c", 7⟩, ⟨"§ 3 a, stk. 3", "3 a", 1⟩, ⟨"§ 3 a, stk. 3", "3 a", 2⟩, ⟨"§ 3 b, stk. 1", "2 j", 1⟩, ⟨"§ 3 b, stk. 2", "2 i", 1⟩, ⟨"§ 3 b, stk. 2", "2 j", 1⟩, ⟨"§ 3 d, stk. 1", "2 i", 2⟩, ⟨"§ 3 d, stk. 1", "3 a", 0⟩, ⟨"§ 3 d, stk. 1", "2 j", 1⟩, ⟨"§ 3 d, stk. 2", "3 b", 0⟩, ⟨"§ 3 d, stk. 2", "3 c", 0⟩, ⟨"§ 3 d, stk. 2", "3 e", 0⟩, ⟨"§ 3 e", "2 j", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 1", "1", 2⟩, ⟨"§ 14, stk. 1", "2 d", 1⟩, ⟨"§ 14, stk. 1", "2 e", 1⟩, ⟨"§ 14, stk. 1", "2 h", 1⟩, ⟨"§ 14, stk. 1", "2 h", 2⟩, ⟨"§ 14, stk. 1", "2 h", 4⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "2 i", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2 c, stk. 2", "§ 2", "repealed_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250154229
