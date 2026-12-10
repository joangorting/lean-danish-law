import DkLaw.Basic

namespace DkLaw.D.A20200088130
open DkLaw

def law : Law :=
  ⟨"A20200088130", "/eli/lta/2020/881", "LOVH",
   "Lov om udbygning og drift af Flyvestation Skrydstrup", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "7", 5⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "1", 2⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 5", "1", 2⟩, ⟨"§ 8, stk. 1", "7", 5⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "1", 4⟩, ⟨"§ 9, stk. 2", "1", 4⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 9, stk. 6", "9", 4⟩, ⟨"§ 9, stk. 7", "1", 4⟩, ⟨"§ 10, stk. 1", "1", 4⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 1", "7", 5⟩, ⟨"§ 11, stk. 2", "7", 5⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 1", "1", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 15, stk. 2", "16", 0⟩, ⟨"§ 15, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200088130
