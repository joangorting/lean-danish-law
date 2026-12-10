import DkLaw.Basic

namespace DkLaw.D.A20110010230
open DkLaw

def law : Law :=
  ⟨"A20110010230", "/eli/lta/2011/102", "LOVH",
   "Lov om forbrugeraftaler om brugsret til logi på timesharebasis, længerevarende ferieprodukter m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "5", 1⟩, ⟨"§ 7, stk. 5", "9", 0⟩, ⟨"§ 7, stk. 5", "14", 0⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "10", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 1", "7", 6⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 1", "9", 4⟩, ⟨"§ 10, stk. 2", "5", 1⟩, ⟨"§ 10, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "9", 2⟩, ⟨"§ 10, stk. 2", "9", 4⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 2", "3", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 2", "9", 4⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "3", 0⟩, ⟨"§ 16, stk. 3", "9", 4⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 1", "7", 1⟩, ⟨"§ 18, stk. 1", "8", 2⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "16", 1⟩, ⟨"§ 19, stk. 1", "1", 0⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "7", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 20", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20110010230
