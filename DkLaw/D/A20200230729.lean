import DkLaw.Basic

namespace DkLaw.D.A20200230729
open DkLaw

def law : Law :=
  ⟨"A20200230729", "/eli/lta/2020/2307", "LBKH",
   "Bekendtgørelse for Grønland af lov om dansk indfødsret", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ (.node .leaf "10 a" ⟨"repealed", 0, []⟩ .leaf)) "10 b" ⟨"repealed", 0, []⟩ (.node (.node .leaf "10 c" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node .leaf "12" ⟨"active", 9, []⟩ .leaf))) "12 a" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "2 a" ⟨"active", 3, []⟩ .leaf) "2 b" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "4 a" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"repealed", 0, []⟩ .leaf) "8" ⟨"active", 3, []⟩ .leaf)) "8 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "8 b" ⟨"active", 2, []⟩ .leaf) "8 c" ⟨"active", 1, []⟩ (.node .leaf "8 d" ⟨"active", 2, []⟩ .leaf)) "8 e" ⟨"active", 1, []⟩ (.node (.node .leaf "9" ⟨"active", 2, []⟩ .leaf) "9 a" ⟨"repealed", 0, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 4 a, stk. 1", "3", 0⟩, ⟨"§ 4 a, stk. 1", "4", 0⟩, ⟨"§ 4 a, stk. 2", "3", 0⟩, ⟨"§ 4 a, stk. 2", "4", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 8 b, stk. 2", "8 b", 1⟩, ⟨"§ 8 c", "8 a", 0⟩, ⟨"§ 8 c", "8 b", 0⟩, ⟨"§ 8 d, stk. 1", "8 a", 0⟩, ⟨"§ 8 e", "8 a", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "6", 2⟩, ⟨"§ 12, stk. 4", "3", 0⟩, ⟨"§ 12, stk. 4", "4", 0⟩, ⟨"§ 12 a, stk. 2", "12 a", 1⟩, ⟨"§ 13, stk. 1", "1", 1⟩, ⟨"§ 13, stk. 2", "4", 0⟩, ⟨"§ 13, stk. 4", "8", 1⟩, ⟨"§ 13, stk. 5", "3", 0⟩, ⟨"§ 13, stk. 5", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200230729
