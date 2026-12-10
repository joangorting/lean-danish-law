import DkLaw.Basic

namespace DkLaw.D.B20100012805
open DkLaw

def law : Law :=
  ⟨"B20100012805", "/eli/lta/2010/128", "BEKH",
   "Bekendtgørelse om dommeres varetagelse af hverv som formænd eller næstformænd for et privat klage- eller ankenævn godkendt i medfør af lov om forbrugerklager", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100012805
