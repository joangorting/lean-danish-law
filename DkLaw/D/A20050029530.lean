import DkLaw.Basic

namespace DkLaw.D.A20050029530
open DkLaw

def law : Law :=
  ⟨"A20050029530", "/eli/lta/2005/295", "LOVH",
   "Lov om fremskaffelse af humant blod til behandlingsformål (blodforsyningsloven)", "Blodforsyningsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 5⟩, ⟨"§ 4, stk. 3", "4", 5⟩, ⟨"§ 4, stk. 4", "4", 5⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 1", "6", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "6", 3⟩, ⟨"§ 11, stk. 1", "6", 4⟩, ⟨"§ 11, stk. 1", "6", 5⟩, ⟨"§ 11, stk. 1", "7", 1⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 1", "6", 1⟩, ⟨"§ 13, stk. 1", "8", 1⟩, ⟨"§ 13, stk. 1", "8", 3⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 2", "8", 2⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 1", "3", 2⟩, ⟨"§ 14, stk. 1", "3", 3⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "6", 1⟩, ⟨"§ 14, stk. 1", "8", 1⟩, ⟨"§ 14, stk. 1", "8", 2⟩, ⟨"§ 14, stk. 1", "8", 3⟩, ⟨"§ 15, stk. 2", "6", 0⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 15, stk. 2", "12", 1⟩, ⟨"§ 15, stk. 2", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20050029530
