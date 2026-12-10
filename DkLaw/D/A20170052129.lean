import DkLaw.Basic

namespace DkLaw.D.A20170052129
open DkLaw

def law : Law :=
  ⟨"A20170052129", "/eli/lta/2017/521", "LBKH",
   "Bekendtgørelse af lov om pristalsreguleret alderdomsforsikring og alderdomsopsparing", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3 a" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3 a, stk. 1", "4", 0⟩, ⟨"§ 3 a, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 3", "6", 1⟩, ⟨"§ 5, stk. 4", "6", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 6, stk. 1", "5", 4⟩, ⟨"§ 6, stk. 2", "3 a", 0⟩, ⟨"§ 6, stk. 3", "4", 2⟩, ⟨"§ 6, stk. 3", "12", 4⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "7", 2⟩, ⟨"§ 6, stk. 5", "3 a", 0⟩, ⟨"§ 7, stk. 2", "5", 2⟩, ⟨"§ 12, stk. 3", "4", 2⟩, ⟨"§ 12, stk. 3", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170052129
