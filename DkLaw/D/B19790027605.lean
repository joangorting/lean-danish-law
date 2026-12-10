import DkLaw.Basic

namespace DkLaw.D.B19790027605
open DkLaw

def law : Law :=
  ⟨"B19790027605", "/eli/lta/1979/276", "BEKH",
   "Bekendtgørelse om fastsættelse af vederlag til de i lov om retsforholdet mellem arbejdsgivere og funktionærer omhandlede mæglingsmænd", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "18", 1⟩, ⟨"§ 1, stk. 1", "18", 2⟩, ⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 18", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 18", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19790027605
