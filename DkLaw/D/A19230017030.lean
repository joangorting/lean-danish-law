import DkLaw.Basic

namespace DkLaw.D.A19230017030
open DkLaw

def law : Law :=
  ⟨"A19230017030", "/eli/lta/1923/170", "LOVH",
   "Lov om Underretsdommernes Befordring paa Embedsrejser.(* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "145", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 145", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19230017030
