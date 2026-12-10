import DkLaw.Basic

namespace DkLaw.D.A20240177929
open DkLaw

def law : Law :=
  ⟨"A20240177929", "/eli/lta/2024/1779", "LBKH",
   "Bekendtgørelse af lov om Ligebehandlingsnævnet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 1", "1", 4⟩, ⟨"§ 1, stk. 1", "1", 5⟩, ⟨"§ 1, stk. 1", "1", 6⟩, ⟨"§ 1, stk. 1", "1", 7⟩, ⟨"§ 1, stk. 7", "1", 9⟩, ⟨"§ 1, stk. 7", "1", 5⟩, ⟨"§ 1, stk. 7", "2", 0⟩, ⟨"§ 1, stk. 7", "1", 6⟩, ⟨"§ 1, stk. 7", "1", 7⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 3⟩, ⟨"§ 2, stk. 1", "1", 4⟩, ⟨"§ 2, stk. 1", "1", 5⟩, ⟨"§ 2, stk. 1", "1", 6⟩, ⟨"§ 2, stk. 1", "1", 7⟩, ⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 3⟩, ⟨"§ 2, stk. 2", "1", 4⟩, ⟨"§ 2, stk. 2", "1", 5⟩, ⟨"§ 2, stk. 2", "1", 6⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 7, stk. 2", "1", 7⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240177929
