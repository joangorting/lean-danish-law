import DkLaw.Basic

namespace DkLaw.D.A20140095529
open DkLaw

def law : Law :=
  ⟨"A20140095529", "/eli/lta/2014/955", "LBKH",
   "Bekendtgørelse af lov om krav til kvalitet og sikkerhed ved håndtering af humane væv og celler (vævsloven)", "Vævsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "11 a" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 7, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf)) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20 a" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "13", 1⟩, ⟨"§ 8, stk. 1", "15", 1⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "14", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 13, stk. 6", "13", 1⟩, ⟨"§ 13, stk. 6", "13", 2⟩, ⟨"§ 13, stk. 6", "13", 3⟩, ⟨"§ 13, stk. 6", "13", 4⟩, ⟨"§ 13, stk. 6", "13", 5⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "13", 1⟩, ⟨"§ 17, stk. 1", "13", 2⟩, ⟨"§ 17, stk. 1", "13", 3⟩, ⟨"§ 17, stk. 1", "13", 4⟩, ⟨"§ 17, stk. 1", "13", 5⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20 a, stk. 2", "20 a", 1⟩, ⟨"§ 20 a, stk. 3", "20 a", 1⟩, ⟨"§ 21, stk. 1", "4", 0⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "11 a", 1⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "13", 1⟩, ⟨"§ 21, stk. 1", "13", 2⟩, ⟨"§ 21, stk. 1", "13", 3⟩, ⟨"§ 21, stk. 1", "13", 4⟩, ⟨"§ 21, stk. 1", "13", 7⟩, ⟨"§ 21, stk. 1", "15", 1⟩, ⟨"§ 21, stk. 1", "9", 1⟩, ⟨"§ 21, stk. 1", "14", 2⟩, ⟨"§ 22, stk. 2", "4", 0⟩, ⟨"§ 22, stk. 2", "5", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 1", "5", 0⟩, ⟨"§ 23, stk. 2", "22", 2⟩, ⟨"§ 23, stk. 2", "4", 0⟩, ⟨"§ 23, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140095529
