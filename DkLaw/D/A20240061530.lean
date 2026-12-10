import DkLaw.Basic

namespace DkLaw.D.A20240061530
open DkLaw

def law : Law :=
  ⟨"A20240061530", "/eli/lta/2024/615", "LOVH",
   "Lov om visse medietjenesteudbyderes bidrag til fremme af dansk kultur (kulturbidragsloven)", "Kulturbidragsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 3⟩, ⟨"§ 4, stk. 2", "5", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 4⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 2", "4", 2⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 3", "4", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 1", "4", 2⟩, ⟨"§ 9, stk. 2", "4", 2⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 1", "4", 2⟩, ⟨"§ 12, stk. 1", "7", 1⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 13, stk. 2", "4", 1⟩, ⟨"§ 13, stk. 2", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240061530
