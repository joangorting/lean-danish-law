import DkLaw.Basic

namespace DkLaw.D.A20140151830
open DkLaw

def law : Law :=
  ⟨"A20140151830", "/eli/lta/2014/1518", "LOVH",
   "Lov om Den Danske Naturfond", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "11", 0⟩, ⟨"§ 3, stk. 1", "14", 0⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 3", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 14", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140151830
