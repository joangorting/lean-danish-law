import DkLaw.Basic

namespace DkLaw.D.B19950052705
open DkLaw

def law : Law :=
  ⟨"B19950052705", "/eli/lta/1995/527", "BEKH",
   "Bekendtgørelse om transport af våben, eksplosivstoffer, krigsmateriel og krigsammunition m.v. med civile luftfartøjer.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 2", "4", 2⟩, ⟨"§ 9, stk. 2", "5", 2⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19950052705
