import DkLaw.Basic

namespace DkLaw.D.A19871202414
open DkLaw

def law : Law :=
  ⟨"A19871202414", "/eli/retsinfo/1987/12024", "DSKH",
   "Datasammenskrivning af lov om folkekirkens lønningsvæsen m.m.", "",
   (.node (.node (.node (.node (.node (.node .leaf "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ .leaf) "12" ⟨"repealed", 0, []⟩ (.node .leaf "13" ⟨"repealed", 0, []⟩ .leaf)) "14" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "15" ⟨"repealed", 0, []⟩ .leaf) "16" ⟨"repealed", 0, []⟩ .leaf) "17" ⟨"repealed", 0, []⟩ (.node .leaf "18" ⟨"repealed", 0, []⟩ .leaf))) "19" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"repealed", 0, []⟩ .leaf) "21" ⟨"repealed", 0, []⟩ (.node .leaf "22" ⟨"repealed", 0, []⟩ .leaf)) "23" ⟨"repealed", 0, []⟩ (.node (.node .leaf "24" ⟨"repealed", 0, []⟩ .leaf) "25" ⟨"repealed", 0, []⟩ (.node .leaf "26" ⟨"repealed", 0, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"repealed", 0, []⟩ .leaf) "29" ⟨"repealed", 0, []⟩ .leaf) "30" ⟨"repealed", 0, []⟩ (.node .leaf "31" ⟨"repealed", 0, []⟩ .leaf)) "32" ⟨"active", 6, []⟩ (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 3, []⟩ (.node .leaf "35" ⟨"active", 3, []⟩ .leaf))) "36" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"repealed", 0, []⟩ .leaf) "38" ⟨"repealed", 0, []⟩ .leaf) "39" ⟨"repealed", 0, []⟩ (.node .leaf "40" ⟨"repealed", 0, []⟩ .leaf)) "41" ⟨"repealed", 0, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"repealed", 0, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19871202414
