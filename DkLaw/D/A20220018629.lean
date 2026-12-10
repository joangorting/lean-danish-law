import DkLaw.Basic

namespace DkLaw.D.A20220018629
open DkLaw

def law : Law :=
  ⟨"A20220018629", "/eli/lta/2022/186", "LBKH",
   "Bekendtgørelse af lov om supplerende bestemmelser til forordning om opstilling af rammer for energimærkning m.v. (produktenergimærkningsloven)", "Produktenergimærkningsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "11 a" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "13" ⟨"repealed", 0, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node .leaf "2 a" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf) "5 a" ⟨"active", 1, []⟩ (.node .leaf "5 b" ⟨"active", 2, []⟩ .leaf)) "5 c" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 2 a, stk. 2", "2 a", 1⟩, ⟨"§ 3, stk. 2", "7", 2⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 3, stk. 6", "3", 4⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 5, stk. 2", "5 b", 0⟩, ⟨"§ 5 c, stk. 1", "5 b", 0⟩, ⟨"§ 5 c, stk. 2", "5 c", 1⟩, ⟨"§ 5 c, stk. 3", "5 c", 2⟩, ⟨"§ 5 c, stk. 4", "5 c", 1⟩, ⟨"§ 5 c, stk. 5", "5 c", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "5 c", 0⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "5 c", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 5", "7", 0⟩, ⟨"§ 11 a", "5 b", 0⟩, ⟨"§ 11 a", "5 c", 0⟩, ⟨"§ 12, stk. 1", "2", 3⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "2", 4⟩, ⟨"§ 12, stk. 1", "2", 5⟩, ⟨"§ 12, stk. 1", "5", 1⟩, ⟨"§ 12, stk. 1", "5 a", 0⟩, ⟨"§ 12, stk. 1", "5 b", 0⟩, ⟨"§ 14, stk. 3", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220018629
