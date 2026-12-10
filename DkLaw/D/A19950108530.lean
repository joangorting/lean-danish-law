import DkLaw.Basic

namespace DkLaw.D.A19950108530
open DkLaw

def law : Law :=
  ⟨"A19950108530", "/eli/lta/1995/1085", "LOVH",
   "Lov om regionale kulturforsøg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 4", "3 c", 0⟩, ⟨"§ 4", "3 d", 0⟩, ⟨"§ 4", "3 e", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "7", 0⟩, ⟨"§ 4", "11", 1⟩, ⟨"§ 4", "11", 3⟩, ⟨"§ 4", "12", 0⟩, ⟨"§ 4", "13", 1⟩, ⟨"§ 4", "17", 0⟩, ⟨"§ 4", "18", 0⟩, ⟨"§ 4", "20", 0⟩, ⟨"§ 4", "21", 0⟩, ⟨"§ 4", "26", 0⟩, ⟨"§ 4", "30", 1⟩, ⟨"§ 4", "34", 3⟩, ⟨"§ 4", "34", 4⟩, ⟨"§ 4", "24", 1⟩, ⟨"§ 4", "24", 2⟩, ⟨"§ 4", "24", 3⟩, ⟨"§ 4", "25", 0⟩, ⟨"§ 4", "9", 1⟩, ⟨"§ 4", "9", 2⟩, ⟨"§ 4", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 3 c", "missing_para"⟩, ⟨"§ 4", "§ 3 d", "missing_para"⟩, ⟨"§ 4", "§ 3 e", "missing_para"⟩, ⟨"§ 4", "§ 11", "missing_para"⟩, ⟨"§ 4", "§ 11", "missing_para"⟩, ⟨"§ 4", "§ 12", "missing_para"⟩, ⟨"§ 4", "§ 13", "missing_para"⟩, ⟨"§ 4", "§ 17", "missing_para"⟩, ⟨"§ 4", "§ 18", "missing_para"⟩, ⟨"§ 4", "§ 20", "missing_para"⟩, ⟨"§ 4", "§ 21", "missing_para"⟩, ⟨"§ 4", "§ 26", "missing_para"⟩, ⟨"§ 4", "§ 30", "missing_para"⟩, ⟨"§ 4", "§ 34", "missing_para"⟩, ⟨"§ 4", "§ 34", "missing_para"⟩, ⟨"§ 4", "§ 24", "missing_para"⟩, ⟨"§ 4", "§ 24", "missing_para"⟩, ⟨"§ 4", "§ 24", "missing_para"⟩, ⟨"§ 4", "§ 25", "missing_para"⟩, ⟨"§ 4", "§ 9", "missing_para"⟩, ⟨"§ 4", "§ 9", "missing_para"⟩, ⟨"§ 4", "§ 10", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19950108530
