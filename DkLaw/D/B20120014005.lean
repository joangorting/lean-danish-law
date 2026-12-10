import DkLaw.Basic

namespace DkLaw.D.B20120014005
open DkLaw

def law : Law :=
  ⟨"B20120014005", "/eli/lta/2012/140", "BEKH",
   "Bekendtgørelse om konfliktråd i sager om tilhold, opholdsforbud og bortvisning", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 4⟩, ⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 1, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120014005
