import DkLaw.Basic

namespace DkLaw.D.B20160142705
open DkLaw

def law : Law :=
  ⟨"B20160142705", "/eli/lta/2016/1427", "BEKH",
   "Bekendtgørelse om diæter m.v. til medlemmer af menighedsråd, provstiudvalg, budgetudvalg og stiftsråd m.v. samt til bygningskyndige deltagere i synsforretninger", "Diætbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 2⟩, ⟨"§ 2", "1", 3⟩, ⟨"§ 2", "1", 4⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "1", 2⟩, ⟨"§ 3, stk. 4", "1", 3⟩, ⟨"§ 3, stk. 4", "1", 4⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 6", "1", 2⟩, ⟨"§ 6", "1", 3⟩, ⟨"§ 6", "1", 4⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 14", "1", 2⟩, ⟨"§ 14", "1", 3⟩, ⟨"§ 14", "1", 4⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 2", "14", 0⟩, ⟨"§ 17, stk. 2", "15", 0⟩, ⟨"§ 17, stk. 3", "14", 0⟩, ⟨"§ 17, stk. 3", "15", 0⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160142705
