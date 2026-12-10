import DkLaw.Basic

namespace DkLaw.D.A20210015930
open DkLaw

def law : Law :=
  ⟨"A20210015930", "/eli/lta/2021/159", "LOVH",
   "Lov om forebyggelse af smitte med covid-19, når arbejdsgivere stiller bolig til rådighed for ansatte", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 7, stk. 1", "4", 3⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 1", "4", 2⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 2", "3", 4⟩, ⟨"§ 12, stk. 3", "4", 2⟩, ⟨"§ 15, stk. 2", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210015930
