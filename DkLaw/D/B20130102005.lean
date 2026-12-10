import DkLaw.Basic

namespace DkLaw.D.B20130102005
open DkLaw

def law : Law :=
  ⟨"B20130102005", "/eli/lta/2013/1020", "BEKH",
   "Bekendtgørelse om afslutning af periode med midlertidig fastsættelse af afgift til finansiering af initiativer til styrkelse af fødevaresikkerhed og dyrevelfærd", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130102005
