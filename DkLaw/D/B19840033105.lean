import DkLaw.Basic

namespace DkLaw.D.B19840033105
open DkLaw

def law : Law :=
  ⟨"B19840033105", "/eli/lta/1984/331", "BEKH",
   "Bekendtgørelse om indbetaling af pensionsbidrag for medlemmer af apotekervæsenets pensionsordning for 2. halvår af 1984", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "26", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "26", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 26", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 26", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19840033105
