import DkLaw.Basic

namespace DkLaw.D.A20070053630
open DkLaw

def law : Law :=
  ⟨"A20070053630", "/eli/lta/2007/536", "LOVH",
   "Lov om De Nationale Geologiske Undersøgelser for Danmark og Grønland", "GEUS-loven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 3", "15", 0⟩, ⟨"§ 14, stk. 3", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 6", "missing_para"⟩, ⟨"§ 9, stk. 1", "§ 10", "missing_para"⟩, ⟨"§ 14, stk. 3", "§ 15", "missing_para"⟩, ⟨"§ 14, stk. 3", "§ 16", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20070053630
