import DkLaw.Basic

namespace DkLaw.D.B19980088705
open DkLaw

def law : Law :=
  ⟨"B19980088705", "/eli/lta/1998/887", "BEKH",
   "Bekendtgørelse efter ejendomsavancebeskatningsloven om stuehusværdi og afløsning af jordrente", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "21", 1⟩, ⟨"§ 2", "22", 1⟩, ⟨"§ 3, stk. 1", "21", 2⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "22", 2⟩, ⟨"§ 4", "23", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 21", "missing_para"⟩, ⟨"§ 2", "§ 22", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 21", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 22", "missing_para"⟩, ⟨"§ 4", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19980088705
