import DkLaw.Basic

namespace DkLaw.D.B20120025203
open DkLaw

def law : Law :=
  ⟨"B20120025203", "/eli/lta/2012/252", "ANDH",
   "Anordning om nye bestemmelser for den ved kongeligt reskript af 24. september 1772 anordnede kommission for Det Arnamagnæanske Legats (Den arnamagnæanske Stiftelses) bestyrelse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120025203
