import DkLaw.Basic

namespace DkLaw.D.A20170051929
open DkLaw

def law : Law :=
  ⟨"A20170051929", "/eli/lta/2017/519", "LBKH",
   "Bekendtgørelse af lov om en tjenestemandsret for Grønlands hjemmestyres og kommunernes tjenestemænd i Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "1 b" ⟨"active", 3, []⟩ (.node .leaf "10" ⟨"active", 1, []⟩ .leaf)) "11" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 5, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf) "5 a" ⟨"active", 1, []⟩ (.node .leaf "5 b" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 6", "1", 3⟩, ⟨"§ 1 a", "1", 4⟩, ⟨"§ 1 a", "1", 6⟩, ⟨"§ 2, stk. 1", "1", 3⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 5", "5", 2⟩, ⟨"§ 2, stk. 5", "4", 3⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 3", "1", 3⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 3", "1", 3⟩, ⟨"§ 4, stk. 3", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "1", 3⟩, ⟨"§ 5, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 2", "1", 3⟩, ⟨"§ 11, stk. 2", "7", 3⟩, ⟨"§ 12, stk. 2", "7", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170051929
