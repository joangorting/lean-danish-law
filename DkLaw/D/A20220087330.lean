import DkLaw.Basic

namespace DkLaw.D.A20220087330
open DkLaw

def law : Law :=
  ⟨"A20220087330", "/eli/lta/2022/873", "LOVH",
   "Lov om Det Centrale Dna-profilregister og Det Centrale Fingeraftryksregister", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 6, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "2", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "721", 1⟩, ⟨"§ 6, stk. 2", "2", 1⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "2", 1⟩, ⟨"§ 7", "3", 1⟩, ⟨"§ 7", "6", 4⟩, ⟨"§ 7", "6", 5⟩, ⟨"§ 7", "6", 6⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 13", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 1", "§ 721", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220087330
