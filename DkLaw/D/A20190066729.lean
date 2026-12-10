import DkLaw.Basic

namespace DkLaw.D.A20190066729
open DkLaw

def law : Law :=
  ⟨"A20190066729", "/eli/lta/2019/667", "LBKH",
   "Bekendtgørelse af lov om administration af Det Europæiske Økonomiske Fællesskabs forordninger om indførelse af europæiske økonomiske firmagrupper", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "1 a" ⟨"active", 8, []⟩ (.node .leaf "1 b" ⟨"active", 1, []⟩ .leaf)) "1 c" ⟨"active", 1, []⟩ (.node (.node .leaf "1 d" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "2 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1 a, stk. 3", "1", 1⟩, ⟨"§ 1 a, stk. 7", "1 a", 3⟩, ⟨"§ 1 a, stk. 7", "1 a", 6⟩, ⟨"§ 1 a, stk. 8", "1 a", 1⟩, ⟨"§ 1 a, stk. 8", "1 a", 3⟩, ⟨"§ 1 d, stk. 1", "1 a", 0⟩, ⟨"§ 1 d, stk. 2", "1 a", 6⟩, ⟨"§ 1 d, stk. 2", "2 a", 1⟩, ⟨"§ 1 d, stk. 3", "1 d", 2⟩, ⟨"§ 2 a, stk. 2", "5", 6⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 3", "1 a", 0⟩, ⟨"§ 5, stk. 4", "1 a", 0⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 7, stk. 2", "1 a", 3⟩, ⟨"§ 7, stk. 2", "1 a", 5⟩, ⟨"§ 7, stk. 2", "1 a", 6⟩, ⟨"§ 8", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190066729
