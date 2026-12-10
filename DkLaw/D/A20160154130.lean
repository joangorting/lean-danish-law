import DkLaw.Basic

namespace DkLaw.D.A20160154130
open DkLaw

def law : Law :=
  ⟨"A20160154130", "/eli/lta/2016/1541", "LOVH",
   "Lov om behandling af erstatningssager vedrørende overtrædelser af konkurrenceretten", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 8, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 4", "8", 5⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 6", "8", 4⟩, ⟨"§ 17, stk. 2", "1", 0⟩, ⟨"§ 17, stk. 2", "3", 0⟩, ⟨"§ 17, stk. 2", "8", 0⟩, ⟨"§ 17, stk. 2", "11", 0⟩, ⟨"§ 17, stk. 2", "12", 1⟩, ⟨"§ 17, stk. 2", "14", 0⟩, ⟨"§ 17, stk. 2", "15", 0⟩, ⟨"§ 17, stk. 3", "2", 0⟩, ⟨"§ 17, stk. 3", "4", 0⟩, ⟨"§ 17, stk. 3", "7", 0⟩, ⟨"§ 17, stk. 3", "12", 2⟩, ⟨"§ 17, stk. 3", "13", 0⟩, ⟨"§ 17, stk. 3", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160154130
