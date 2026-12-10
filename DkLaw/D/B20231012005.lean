import DkLaw.Basic

namespace DkLaw.D.B20231012005
open DkLaw

def law : Law :=
  ⟨"B20231012005", "/eli/retsinfo/2023/10120", "BEKH",
   "BL 8-15 Bestemmelser for civil luftfart, der supplerer EU-forordning 376/2014 om indberetning og analyse af samt opfølgning på begivenheder indenfor civil luftfart Udgave 2, 22. november 2023", "BL 8-15, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20231012005
