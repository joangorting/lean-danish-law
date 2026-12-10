import DkLaw.Basic

namespace DkLaw.D.A20020042530
open DkLaw

def law : Law :=
  ⟨"A20020042530", "/eli/lta/2002/425", "LOVH",
   "Lov om ophævelse af lov om erhvervsudvikling og om ændring af lov om erhvervsfremme", "",
   (.node .leaf "13 f" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 13 f, stk. 1", "2", 0⟩, ⟨"§ 13 f, stk. 1", "3", 0⟩, ⟨"§ 13 f, stk. 1", "14", 0⟩, ⟨"§ 13 f, stk. 3", "16", 0⟩, ⟨"§ 13 f, stk. 2", "10", 0⟩, ⟨"§ 13 f, stk. 2", "11", 0⟩, ⟨"§ 13 f, stk. 3", "10", 4⟩, ⟨"§ 13 f, stk. 3", "11", 4⟩, ⟨"§ 13 f, stk. 3", "3", 0⟩, ⟨"§ 13 f, stk. 2", "10", 4⟩, ⟨"§ 13 f, stk. 2", "11", 4⟩, ⟨"§ 13 f, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13 f, stk. 1", "§ 2", "missing_para"⟩, ⟨"§ 13 f, stk. 1", "§ 3", "missing_para"⟩, ⟨"§ 13 f, stk. 1", "§ 14", "missing_para"⟩, ⟨"§ 13 f, stk. 3", "§ 16", "missing_para"⟩, ⟨"§ 13 f, stk. 2", "§ 10", "missing_para"⟩, ⟨"§ 13 f, stk. 2", "§ 11", "missing_para"⟩, ⟨"§ 13 f, stk. 3", "§ 10", "missing_para"⟩, ⟨"§ 13 f, stk. 3", "§ 11", "missing_para"⟩, ⟨"§ 13 f, stk. 3", "§ 3", "missing_para"⟩, ⟨"§ 13 f, stk. 2", "§ 10", "missing_para"⟩, ⟨"§ 13 f, stk. 2", "§ 11", "missing_para"⟩, ⟨"§ 13 f, stk. 2", "§ 4", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20020042530
