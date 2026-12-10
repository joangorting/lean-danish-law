import DkLaw.Basic

namespace DkLaw.D.A20170074629
open DkLaw

def law : Law :=
  ⟨"A20170074629", "/eli/lta/2017/746", "LBKH",
   "Bekendtgørelse af lov om infrastruktur for geografisk information i Den Europæiske Union", "Inspire-loven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 9, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 2⟩, ⟨"§ 1, stk. 3", "2", 2⟩, ⟨"§ 1, stk. 4", "5", 2⟩, ⟨"§ 1, stk. 7", "1", 1⟩, ⟨"§ 1, stk. 7", "1", 2⟩, ⟨"§ 1, stk. 7", "1", 3⟩, ⟨"§ 1, stk. 7", "1", 4⟩, ⟨"§ 1, stk. 7", "1", 5⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 4", "4", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 8, stk. 1", "2", 2⟩, ⟨"§ 8, stk. 2", "2", 2⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 1⟩, ⟨"§ 8, stk. 6", "8", 2⟩, ⟨"§ 8, stk. 6", "8", 4⟩, ⟨"§ 8, stk. 7", "8", 1⟩, ⟨"§ 8, stk. 7", "8", 2⟩, ⟨"§ 8, stk. 7", "8", 4⟩, ⟨"§ 8, stk. 7", "8", 5⟩, ⟨"§ 8, stk. 7", "8", 6⟩, ⟨"§ 8, stk. 8", "8", 2⟩, ⟨"§ 8, stk. 8", "8", 4⟩, ⟨"§ 8, stk. 8", "8", 1⟩, ⟨"§ 8, stk. 9", "1", 2⟩, ⟨"§ 10, stk. 3", "5", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170074629
