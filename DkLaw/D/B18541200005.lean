import DkLaw.Basic

namespace DkLaw.D.B18541200005
open DkLaw

def law : Law :=
  ⟨"B18541200005", "/eli/retsinfo/1854/12000", "BEKH",
   "Bekjendtgørelse ang. Adgang for Præster til at erholde Tilladelse til at prædike over andre end de befalede Søn- og Helligdagstexter.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18541200005
