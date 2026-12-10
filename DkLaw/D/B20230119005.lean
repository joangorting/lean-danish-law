import DkLaw.Basic

namespace DkLaw.D.B20230119005
open DkLaw

def law : Law :=
  ⟨"B20230119005", "/eli/lta/2023/1190", "BEKH",
   "Bekendtgørelse om stillingsstruktur for kunstnerisk og videnskabeligt personale ved Det Kongelige Danske Kunstakademis Skoler for Arkitektur, Design og Konservering, Arkitektskolen Aarhus samt Designs", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230119005
