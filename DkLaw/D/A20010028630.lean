import DkLaw.Basic

namespace DkLaw.D.A20010028630
open DkLaw

def law : Law :=
  ⟨"A20010028630", "/eli/lta/2001/286", "LOVH",
   "Lov om sociale klausuler på offentlige tilskudsområder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22 a" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "19", 0⟩, ⟨"§ 6", "22", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 9", "21", 0⟩, ⟨"§ 10", "18 m", 0⟩, ⟨"§ 11", "30 n", 0⟩, ⟨"§ 12", "15", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 15", "22", 0⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 16", "6 b", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 19", "missing_para"⟩, ⟨"§ 6", "§ 22", "missing_para"⟩, ⟨"§ 9", "§ 21", "missing_para"⟩, ⟨"§ 10", "§ 18 m", "missing_para"⟩, ⟨"§ 11", "§ 30 n", "missing_para"⟩, ⟨"§ 15", "§ 22", "missing_para"⟩, ⟨"§ 16", "§ 6 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20010028630
