import DkLaw.Basic

namespace DkLaw.D.A20190078729
open DkLaw

def law : Law :=
  ⟨"A20190078729", "/eli/lta/2019/787", "LBKH",
   "Bekendtgørelse af lov om videregående kunstneriske uddannelsesinstitutioner", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "11 a" ⟨"repealed", 0, []⟩ .leaf) "11 b" ⟨"active", 7, []⟩ .leaf)) "11 c" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "11 d" ⟨"active", 2, []⟩ .leaf) "11 e" ⟨"active", 2, []⟩ .leaf) "12" ⟨"active", 1, []⟩ (.node .leaf "13" ⟨"active", 7, []⟩ .leaf))) "14" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "14 a" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "15 a" ⟨"active", 3, []⟩ (.node (.node .leaf "15 b" ⟨"active", 7, []⟩ .leaf) "15 c" ⟨"active", 6, []⟩ .leaf)) "15 d" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "16 a" ⟨"active", 4, []⟩ .leaf) "16 b" ⟨"active", 1, []⟩ (.node .leaf "16 c" ⟨"active", 4, []⟩ .leaf)))) "16 d" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "16 e" ⟨"active", 1, []⟩ .leaf) "16 f" ⟨"active", 4, []⟩ .leaf) "16 g" ⟨"active", 1, []⟩ (.node (.node .leaf "16 h" ⟨"active", 1, []⟩ .leaf) "16 i" ⟨"active", 1, []⟩ .leaf)) "17" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "2 a" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"repealed", 0, []⟩ .leaf))) "4" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "5" ⟨"repealed", 0, []⟩ .leaf) "6" ⟨"repealed", 0, []⟩ .leaf) "7" ⟨"repealed", 0, []⟩ (.node (.node .leaf "7 a" ⟨"repealed", 0, []⟩ .leaf) "7 b" ⟨"repealed", 0, []⟩ .leaf)) "8" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "9" ⟨"active", 2, []⟩ .leaf) "9 a" ⟨"active", 2, []⟩ .leaf) "9 b" ⟨"active", 5, []⟩ (.node .leaf "9 c" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 9 b, stk. 1", "9", 1⟩, ⟨"§ 9 b, stk. 2", "9 b", 1⟩, ⟨"§ 9 c, stk. 2", "9 c", 1⟩, ⟨"§ 10, stk. 1", "9 a", 1⟩, ⟨"§ 10, stk. 1", "9 a", 2⟩, ⟨"§ 11 b, stk. 3", "11 b", 4⟩, ⟨"§ 11 b, stk. 6", "11 b", 1⟩, ⟨"§ 11 b, stk. 7", "11 c", 1⟩, ⟨"§ 11 d, stk. 1", "11 b", 1⟩, ⟨"§ 11 d, stk. 2", "11 b", 1⟩, ⟨"§ 11 e, stk. 1", "11 b", 1⟩, ⟨"§ 13, stk. 3", "9 a", 2⟩, ⟨"§ 13, stk. 6", "13", 5⟩, ⟨"§ 15 a, stk. 2", "15 a", 1⟩, ⟨"§ 15 a, stk. 3", "15 a", 1⟩, ⟨"§ 15 b, stk. 2", "15 b", 1⟩, ⟨"§ 15 b, stk. 3", "15 b", 1⟩, ⟨"§ 15 b, stk. 4", "15 b", 1⟩, ⟨"§ 15 b, stk. 4", "15 b", 3⟩, ⟨"§ 15 b, stk. 5", "15 b", 1⟩, ⟨"§ 15 b, stk. 5", "15 b", 3⟩, ⟨"§ 15 c, stk. 1", "15 b", 1⟩, ⟨"§ 15 c, stk. 1", "15 b", 0⟩, ⟨"§ 15 c, stk. 2", "15 b", 1⟩, ⟨"§ 15 c, stk. 2", "15 b", 0⟩, ⟨"§ 15 c, stk. 3", "15 c", 1⟩, ⟨"§ 15 c, stk. 3", "15 c", 2⟩, ⟨"§ 15 c, stk. 5", "15 c", 4⟩, ⟨"§ 16 c, stk. 2", "16 f", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190078729
