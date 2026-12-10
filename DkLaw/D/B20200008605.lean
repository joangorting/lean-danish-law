import DkLaw.Basic

namespace DkLaw.D.B20200008605
open DkLaw

def law : Law :=
  ⟨"B20200008605", "/eli/lta/2020/86", "BEKH",
   "Bekendtgørelse om tidspunktet for tiltræden af den kandidat, der ved valget af danske medlemmer til Europa-Parlamentet i 2019 for valgperioden 2019-2024 opnåede det 14. mandat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200008605
