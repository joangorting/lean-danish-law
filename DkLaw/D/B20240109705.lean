import DkLaw.Basic

namespace DkLaw.D.B20240109705
open DkLaw

def law : Law :=
  ⟨"B20240109705", "/eli/lta/2024/1097", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om begrænsning af kriminalforsorgens pligt til at udarbejde handleplaner efter straffuldbyrdelsesloven for indsatte, prøveløsladte og betinget dømte", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240109705
