import DkLaw.Basic

namespace DkLaw.D.A20210258430
open DkLaw

def law : Law :=
  ⟨"A20210258430", "/eli/lta/2021/2584", "LOVH",
   "Lov om Hav-, Fiskeri- og Akvakulturfonden", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 4", "1", 2⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "2", 3⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 2", "1", 2⟩, ⟨"§ 14, stk. 1", "10", 1⟩, ⟨"§ 14, stk. 1", "10", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210258430
