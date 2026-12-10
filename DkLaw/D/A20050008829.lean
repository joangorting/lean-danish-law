import DkLaw.Basic

namespace DkLaw.D.A20050008829
open DkLaw

def law : Law :=
  ⟨"A20050008829", "/eli/lta/2005/88", "LBKH",
   "Bekendtgørelse af lov om visse almennyttige boligafdelingers omprioritering m.v.", "Omprioriteringsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 10, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 1, stk. 4", "1", 5⟩, ⟨"§ 1, stk. 4", "1", 6⟩, ⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 1, stk. 7", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 3⟩, ⟨"§ 2, stk. 5", "5", 2⟩, ⟨"§ 2, stk. 8", "2", 3⟩, ⟨"§ 2, stk. 9", "5", 0⟩, ⟨"§ 2, stk. 9", "2", 8⟩, ⟨"§ 2, stk. 10", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "5", 2⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 7, stk. 1", "1", 6⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "1", 7⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 4", "7", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "1", 6⟩, ⟨"§ 10, stk. 2", "39", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "1", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 5", "30", 6⟩, ⟨"§ 14, stk. 5", "40", 0⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 16", "4", 0⟩, ⟨"§ 16", "1", 0⟩, ⟨"§ 16", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 2", "§ 39", "missing_para"⟩, ⟨"§ 14, stk. 5", "§ 30", "missing_para"⟩, ⟨"§ 14, stk. 5", "§ 40", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20050008829
