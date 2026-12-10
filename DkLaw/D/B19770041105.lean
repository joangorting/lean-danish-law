import DkLaw.Basic

namespace DkLaw.D.B19770041105
open DkLaw

def law : Law :=
  ⟨"B19770041105", "/eli/lta/1977/411", "BEKH",
   "Bekendtgørelse om regler for omsætning af rente til kapitalbeløb i henhold til lov om erstatning til besættelsestidens ofre", "",
   (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "28", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 28", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19770041105
