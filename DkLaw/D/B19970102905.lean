import DkLaw.Basic

namespace DkLaw.D.B19970102905
open DkLaw

def law : Law :=
  ⟨"B19970102905", "/eli/lta/1997/1029", "BEKH",
   "Bekendtgørelse om aftaler mv. inden for samme virksomhed eller koncern", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 2", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 3", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 4", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 5", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 4", "missing_para"⟩, ⟨"§ 1, stk. 2", "§ 5", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19970102905
