import DkLaw.Basic

namespace DkLaw.D.A20160112429
open DkLaw

def law : Law :=
  ⟨"A20160112429", "/eli/lta/2016/1124", "LBKH",
   "Bekendtgørelse af lov om en kommunal og regional tjenestemandsret", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "1 a" ⟨"active", 3, []⟩ (.node .leaf "10" ⟨"active", 2, []⟩ .leaf)) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ (.node .leaf "14" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 7", "1", 3⟩, ⟨"§ 1, stk. 7", "1", 4⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 7", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 3", "1", 3⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 4", "1", 3⟩, ⟨"§ 3, stk. 4", "1", 4⟩, ⟨"§ 3, stk. 4", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 1", "1", 4⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 3", "2", 1⟩, ⟨"§ 4, stk. 3", "1", 3⟩, ⟨"§ 4, stk. 3", "1", 4⟩, ⟨"§ 4, stk. 4", "2", 1⟩, ⟨"§ 10, stk. 2", "7", 3⟩, ⟨"§ 11, stk. 2", "7", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160112429
